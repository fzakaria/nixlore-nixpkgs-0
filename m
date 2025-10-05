From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats/systemd: make format a function
Date: Sun, 05 Oct 2025 15:14:05 +0000
Message-ID: <448460.c3369123809@nixpkgs.nixlore.dev>
In-Reply-To: <448460@nixpkgs.nixlore.dev>
References: <448460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448460#issuecomment-3369123809
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a backwards incompatibility release note for 25.11, as well as wrapping the `generate` of the non-applied version of the format with an eval warning. Not sure if I should add such a warning for the `type` as well.
