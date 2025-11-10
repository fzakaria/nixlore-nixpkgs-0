From: "minec-aw" <minec-aw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wayfire: 0.9.0 -> 0.10.0
Date: Mon, 10 Nov 2025 00:08:56 +0000
Message-ID: <460056.c3508981306@nixpkgs.nixlore.dev>
In-Reply-To: <460056@nixpkgs.nixlore.dev>
References: <460056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460056#issuecomment-3508981306
X-GitHub-Login: minec-aw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pixdecor crashing wayfire can be fixed by adding this to your configuration:
```nix
environment.variables = {
    GSETTINGS_SCHEMA_DIR="${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";
}; 
```
