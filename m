From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.19.0 -> 0.20.0
Date: Tue, 21 Oct 2025 00:26:30 +0000
Message-ID: <448984.c3424226573@nixpkgs.nixlore.dev>
In-Reply-To: <448984@nixpkgs.nixlore.dev>
References: <448984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448984#issuecomment-3424226573
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `installCheck` phase tries to open `/etc/protocol` in Darwin, and it fails with Sandbox enabled.
