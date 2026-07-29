From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Rails security issue GHSA-xr9x-r78c-5hrm
Date: Wed, 29 Jul 2026 19:04:24 +0000
Message-ID: <547144.c5122316467@nixpkgs.nixlore.dev>
In-Reply-To: <547144@nixpkgs.nixlore.dev>
References: <547144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547144#issuecomment-5122316467
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dawarich: PR https://github.com/NixOS/nixpkgs/pull/546764 was already open and seems to unintentionally fix this issue (by setting `config.active_storage.variant_processor = :disabled`)
