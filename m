From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: phones home
Date: Fri, 21 Nov 2025 02:17:31 +0000
Message-ID: <463514.c3561027829@nixpkgs.nixlore.dev>
In-Reply-To: <463514@nixpkgs.nixlore.dev>
References: <463514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463514#issuecomment-3561027829
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guessing that would be https://github.com/NixOS/nixpkgs/blob/22f52cc6ee8f5d8989d2912db4e645090b78ca34/nixos/modules/services/monitoring/grafana.nix#L1264-L1272

It's set to true by default, but is probably better to set false.
