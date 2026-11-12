From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-migrate: fix startup panic, set version
Date: Thu, 12 Nov 2026 01:54:54 +0000
Message-ID: <584660.c6812076300@nixpkgs.nixlore.dev>
In-Reply-To: <584660@nixpkgs.nixlore.dev>
References: <584660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584660#issuecomment-6812076300
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that Go 1.23 has been out for two years, and this issue still hasn't been fixed, makes me concerned for the project's maintenance status upstream? I do see that their go.mod lists 1.25, how do they build the package? I don't see a reference to that `godebug` variable anywhere.

Also, the Golang team is primarily for things relating to the compiler, rather than packages built in Go generally.
