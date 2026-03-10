From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 10 Mar 2026 13:56:27 +0000
Message-ID: <498543.c4031569766@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4031569766
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know I'm supposed to test or quality-check modules... I used 

```nix
disabledModules = [ "services/misc/radicle.nix" ];
imports         = [ ./modified-radicle.nix ];
```

and checked that my homelab's configs build, but I'd really want to know if there's a better way (also, a way to preview markdown descriptions as rendered by search.nixos.org wouldn't be bad).
