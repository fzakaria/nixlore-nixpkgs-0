From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Fri, 13 Nov 2026 21:30:30 +0000
Message-ID: <569250.c6865395300@nixpkgs.nixlore.dev>
In-Reply-To: <569250@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#issuecomment-6865395300
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor @programmerlexi Could you please revisit the updated implementation? Generation and timestamp information is now included when the installer target has a unique match, and the regression tests were moved into a separate stableEntry test. All eight Limine tests passed locally, and CI is green. Is there anything remaining to address before merging? Thanks!
