From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: cleanup system dependencies
Date: Fri, 06 Nov 2026 19:58:20 +0000
Message-ID: <584124.c6694151727@nixpkgs.nixlore.dev>
In-Reply-To: <584124@nixpkgs.nixlore.dev>
References: <584124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584124#issuecomment-6694151727
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this is probably caused because it's using --set-rpath rather than --add-rpath
