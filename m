From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/blackbox-exporter: migrate to rfc42
Date: Wed, 08 Oct 2025 06:48:20 +0000
Message-ID: <448852.c3379965894@nixpkgs.nixlore.dev>
In-Reply-To: <448852@nixpkgs.nixlore.dev>
References: <448852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448852#issuecomment-3379965894
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change removes the ability for downstream users to add secrets to the config in a safe manner, right? In the [example config](https://github.com/prometheus/blackbox_exporter/blob/80afc9f827a6426c9b846c0fdf66aca5c03054b1/example.yml#L41-L42), they seem to be suggesting that you set headers with tokens. Maybe the new module should provide a way to inject secrets somehow?
