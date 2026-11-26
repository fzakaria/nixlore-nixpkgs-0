From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.0.0 -> 1.1.0
Date: Thu, 26 Nov 2026 19:34:23 +0000
Message-ID: <593663.c7201735057@nixpkgs.nixlore.dev>
In-Reply-To: <593663@nixpkgs.nixlore.dev>
References: <593663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593663#issuecomment-7201735057
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to need `cuda_nvml_dev` in `cudaBuildInputs` (at least then builds okay)
