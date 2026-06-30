From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: Propagate qt6 when built withQt6
Date: Tue, 30 Jun 2026 19:49:35 +0000
Message-ID: <536748.c4847373463@nixpkgs.nixlore.dev>
In-Reply-To: <536748@nixpkgs.nixlore.dev>
References: <536748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536748#issuecomment-4847373463
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do believe qttools should be propagtedBuildInputs, but we need special handling of the propagated qtbase-setup-hook.Maybe an extra hook that make qtbase-setup-hook non blocking even if `dontWrapQtApps = true;` is not specified.
