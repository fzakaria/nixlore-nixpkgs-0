From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: Correct desktop item name and startupWMClass
Date: Thu, 05 Nov 2026 17:49:45 +0000
Message-ID: <583488.r5789448198@nixpkgs.nixlore.dev>
In-Reply-To: <583488@nixpkgs.nixlore.dev>
References: <583488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583488#pullrequestreview-5789448198
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

holding off on approval until the fix from pingdotgg/t3code#31405 is included in the packaged version. 

currently, the app writes a user local `com.t3tools.T3Code.desktop` with `NoDisplay=true`, which would override the renamed launcher and hide it from application menus.

also overlaps with #575686 and #555814, so these should be coordinated.
