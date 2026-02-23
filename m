From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix openssl command
Date: Mon, 23 Feb 2026 22:24:47 +0000
Message-ID: <493440.c3947679454@nixpkgs.nixlore.dev>
In-Reply-To: <493440@nixpkgs.nixlore.dev>
References: <493440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493440#issuecomment-3947679454
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you think 16 bytes should be the correct size? [Upstream documentation](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#secret_key) says AES-256 is used, so that would suggest 32 bytes (256 bits) is the correct value to use. The example command is taken from the upstream sample configuration as well.
