From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocenaudio: crashes when opening any file dialog
Date: Tue, 06 Jan 2026 10:26:41 +0000
Message-ID: <477406.c3714138233@nixpkgs.nixlore.dev>
In-Reply-To: <477406@nixpkgs.nixlore.dev>
References: <477406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477406#issuecomment-3714138233
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround: `XDG_DATA_DIRS="$(realpath $(nix eval --raw nixpkgs#gtk3)/share/gsettings-schemas/*):$XDG_DATA_DIRS" ocenaudio `
