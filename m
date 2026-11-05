From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: remove GO_EXTLINK_ENABLED
Date: Thu, 05 Nov 2026 23:09:12 +0000
Message-ID: <583737.c6671916441@nixpkgs.nixlore.dev>
In-Reply-To: <583737@nixpkgs.nixlore.dev>
References: <583737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583737#issuecomment-6671916441
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105230912.drcPuxqCvpzOi-Dc6gBHdAGI3Rhy6eQ6xii05CslKkw@z>

Depending on what upstream says in https://github.com/golang/go/issues/82887, I may end up dropping this environment variable instead and just fix the static case via separate flags.
