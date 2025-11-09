From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitsi-meet: 1.0.8043 -> 1.0.8792, from GitHub
Date: Sun, 09 Nov 2025 07:13:00 +0000
Message-ID: <426541.c3507595209@nixpkgs.nixlore.dev>
In-Reply-To: <426541@nixpkgs.nixlore.dev>
References: <426541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426541#issuecomment-3507595209
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks element-desktop (by breaking element-web by re-inheriting the olm vulnarabilities) which was removed by https://github.com/NixOS/nixpkgs/pull/335753 and re-introduced here
