From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: harden service
Date: Tue, 03 Mar 2026 10:57:47 +0000
Message-ID: <491858.c3990238623@nixpkgs.nixlore.dev>
In-Reply-To: <491858@nixpkgs.nixlore.dev>
References: <491858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491858#issuecomment-3990238623
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rixxc have you tested uploading to calibre-web with these changes? I think this broke writing to the database and/or moving files after editing the metadata. Something like 
```
ReadWritePaths = config.services.calibre-web.options.calibreLibrary;
```
should probably be added.
