From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 02 Nov 2026 09:53:21 +0000
Message-ID: <565635.c6574144858@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6574144858
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case I'll leave it as is, just to minimize the diff here, and since we've already pretty thoroughly tested this. (Subject to change if the others weigh in differently, of course.) I might later do some clean-up at some point down the line with that in mind, and also try to push Golang PIE forward, if possible. Thanks for the info :)
