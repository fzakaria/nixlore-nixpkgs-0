From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Fri, 25 Sep 2026 08:58:49 +0000
Message-ID: <485993.c5829724241@nixpkgs.nixlore.dev>
In-Reply-To: <485993@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#issuecomment-5829724241
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Sorry for the late re-review, I was in "low-activity" mode on nixpkgs these last months.

This is almost ready to merge, just a few changes I'd suggest:
* Use `buildPythonApplication` instead of `buildPythonPackage` (`buildPythonPackage` is for Python libraries)
* Update the package to the latest 0.0.38
