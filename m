From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_kanidm_1.6.4_=E2=86=92_1.7.3?=
Date: Mon, 01 Sep 2025 16:50:29 +0000
Message-ID: <439180.c3242917421@nixpkgs.nixlore.dev>
In-Reply-To: <439180@nixpkgs.nixlore.dev>
References: <439180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439180#issuecomment-3242917421
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> even though there are no notable changes.

This is not true. kanidm releases regularly contain changes that prevent a new kanidm version from starting when the database is not fixed before.

The kanidm case is similar to postgresql (though not quite as needy), which also needs some database upgrade steps when updating.
