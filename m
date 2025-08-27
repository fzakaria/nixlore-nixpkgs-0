From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 17:00:26 +0000
Message-ID: <435930.rc2304696726@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2304411318@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2304411318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304696726
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix

Yes, the `fetchNextcloudApp.tests` will not work (likely ever).

The correct testing invocation is `nix-build -A tests.fetchNextcloudApp`.
