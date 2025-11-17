From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_kanidm_1.6.4_=E2=86=92_1.7.3?=
Date: Mon, 17 Nov 2025 21:58:12 +0000
Message-ID: <439180.c3544014927@nixpkgs.nixlore.dev>
In-Reply-To: <439180@nixpkgs.nixlore.dev>
References: <439180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439180#issuecomment-3544014927
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the breaking changes can be automatically fixed, upstream kanidm should do this (which would make them non-breaking changes).
I don't think there is much we can do there.
I guess we _could_ provide a `kanidm-client` package that points to the latest version (as the client has no breaking changes) and adventurous users could set it as the server package.
