From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: build aarch64 from source
Date: Mon, 22 Sep 2025 01:44:25 +0000
Message-ID: <445113.c3316485806@nixpkgs.nixlore.dev>
In-Reply-To: <445113@nixpkgs.nixlore.dev>
References: <445113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445113#issuecomment-3316485806
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the scripting additions magically start working? We had issues with arm64e compilation not working. I already have a PR for converting to source build https://github.com/NixOS/nixpkgs/pull/353182 that was separated from https://github.com/NixOS/nixpkgs/pull/352621 because scripting additions wouldn't work with building from source in nixpkgs.
