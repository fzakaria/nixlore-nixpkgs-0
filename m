From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vermin: init
Date: Thu, 29 Oct 2026 21:36:32 +0000
Message-ID: <580660.c6508896267@nixpkgs.nixlore.dev>
In-Reply-To: <580660@nixpkgs.nixlore.dev>
References: <580660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580660#issuecomment-6508896267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything that depends on `python313Packages.python-discovery` (which is currently broken) has to be rebuilt.
EDIT: No, it actually also rebuilds `python314Packages.python-discovery`.
