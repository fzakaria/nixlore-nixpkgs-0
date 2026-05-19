From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: build from source
Date: Tue, 19 May 2026 09:32:26 +0000
Message-ID: <521111.c4486393450@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111#issuecomment-4486393450
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@airone01

yes. something like this graph. one problem is that maven and JUnit could have many dependencies

> would it be a good idea exposing the packages that are only used for bootstrapping (like the pre-1.7 ant)?

they are not expected to be used by nixpkgs users. but it might be helpful to expose them for nixpkgs developers
