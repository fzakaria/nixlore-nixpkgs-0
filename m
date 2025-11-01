From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Fails on eml files/processing emails
Date: Sat, 01 Nov 2025 12:20:46 +0000
Message-ID: <457509.c3476335675@nixpkgs.nixlore.dev>
In-Reply-To: <457509@nixpkgs.nixlore.dev>
References: <457509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457509#issuecomment-3476335675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.

What happens when you run:

```
wget example.com
curl --request POST http://localhost:3000/forms/chromium/convert/html --form files=@index.html -o my.pdf -v
```
