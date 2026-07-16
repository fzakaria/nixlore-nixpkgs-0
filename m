From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2/pcrextend: add pcrosseperator
Date: Thu, 16 Jul 2026 19:07:35 +0000
Message-ID: <542672.r4716885410@nixpkgs.nixlore.dev>
In-Reply-To: <542672@nixpkgs.nixlore.dev>
References: <542672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542672#pullrequestreview-4716885410
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Blocking this because this will break Lanzaboote for all measured boot users.

We need to at a minimum have a way to disable this, but ideally a migration path.
