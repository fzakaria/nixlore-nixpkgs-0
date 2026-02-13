From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: howdy & cosmic: cannot disable howdy for cosmic-greeter
Date: Fri, 13 Feb 2026 01:42:38 +0000
Message-ID: <484990.c3894355538@nixpkgs.nixlore.dev>
In-Reply-To: <484990@nixpkgs.nixlore.dev>
References: <484990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484990#issuecomment-3894355538
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the way to do it is 
```
security.pam.services.greetd.howdy.enable = false;
```
maybe add it to document
