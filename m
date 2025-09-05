From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: fails to launch on x86_64-linux
Date: Fri, 05 Sep 2025 15:41:57 +0000
Message-ID: <440379.c3258828917@nixpkgs.nixlore.dev>
In-Reply-To: <440379@nixpkgs.nixlore.dev>
References: <440379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440379#issuecomment-3258828917
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it's probably not the port then. Just in case (and to double-check) you could try e.g. 

```
services.stirling-pdf.environment = 
{
  SERVER_PORT = 3000;
}
```
