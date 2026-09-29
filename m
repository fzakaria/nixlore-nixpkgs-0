From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: don't copy the build directory with dontUnpack
Date: Tue, 29 Sep 2026 20:10:44 +0000
Message-ID: <568289.c5897843931@nixpkgs.nixlore.dev>
In-Reply-To: <568289@nixpkgs.nixlore.dev>
References: <568289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568289#issuecomment-5897843931
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like several existing dependency failures, jsonfly should have been remedied in a recent PR. The others are tabnine url not working and vim-gml 404 i think. (This should be 0 rebuilds in tree since we don't set that attribute)
