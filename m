From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: Propagate qt6 when built withQt6
Date: Tue, 30 Jun 2026 20:41:29 +0000
Message-ID: <536748.c4847740829@nixpkgs.nixlore.dev>
In-Reply-To: <536748@nixpkgs.nixlore.dev>
References: <536748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536748#issuecomment-4847740829
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qttools also propagates qtbase-setup-hook which affects downstream packages consuming VTK even when they do not use VTK’s Qt components.

That means we (or vtk) should make `find_package(Qt6 ...)` optional?
