From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudsmith-cli: 1.8.3 -> 1.8.7, cloudsmith-api: 2.0.21 -> 2.0.22
Date: Thu, 30 Oct 2025 23:28:53 +0000
Message-ID: <456251.c3470700985@nixpkgs.nixlore.dev>
In-Reply-To: <456251@nixpkgs.nixlore.dev>
References: <456251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456251#issuecomment-3470700985
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the following to install this patch on `aarch64-darwin`:

```
nix profile install 'github:NixOS/nixpkgs?rev=54b9992620a0f617c0031beeb64de38aebef3b89#cloudsmith-cli'
```
I verified that it can print help, but haven't really used it yet.
