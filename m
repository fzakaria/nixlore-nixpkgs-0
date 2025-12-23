From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: put all services into a slice
Date: Tue, 23 Dec 2025 10:32:56 +0000
Message-ID: <473257.r3607503149@nixpkgs.nixlore.dev>
In-Reply-To: <473257@nixpkgs.nixlore.dev>
References: <473257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473257#pullrequestreview-3607503149
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

given that slice names form a dash-separated hierarchy and that system services by default are placed in `system.slice`, this should probably be named `system-matrix_synapse.slice` or something to fit into that hierarchy.
have been using `system-matrix.slice` in my personal infra for a long time, so can confirm that this change is generally very useful for configuring resource limits, especially with many workers.
