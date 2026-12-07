From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}oikb: init at 0.6.0
Date: Mon, 07 Dec 2026 16:42:40 +0000
Message-ID: <570582.c7489102037@nixpkgs.nixlore.dev>
In-Reply-To: <570582@nixpkgs.nixlore.dev>
References: <570582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570582#issuecomment-7489102037
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the simplest setup with

```
   services.oikb = {
    enable = true;

    openWebUiUrl = "http://localhost:8080";
}
```

and the program failed because it could not find the config in /etc. This it needs either a new check or make the config mandatory to work out of the box. 

Can this work without open-webui ? Asking to understnad if 
- options could live in the open-webui module
- or it deserves a flag in open-webui
