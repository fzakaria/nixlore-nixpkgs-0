From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2_1_31: remove
Date: Wed, 05 Nov 2025 01:30:28 +0000
Message-ID: <458671.c3488706994@nixpkgs.nixlore.dev>
In-Reply-To: <458671@nixpkgs.nixlore.dev>
References: <458671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458671#issuecomment-3488706994
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a mess. `rke2_1_31` is EOL but `rke2_stable` still points to `rke_2_31`. The actual current stable is `rke2_1_33`, but this still isn't available in nixpkgs. Converting to draft until https://github.com/NixOS/nixpkgs/pull/431186 is merged
