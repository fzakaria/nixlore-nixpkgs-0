From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 18.11.2 -> 18.11.3
Date: Thu, 14 May 2026 13:08:22 +0000
Message-ID: <520062.c4450930436@nixpkgs.nixlore.dev>
In-Reply-To: <520062@nixpkgs.nixlore.dev>
References: <520062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520062#issuecomment-4450930436
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the gitlab-container-registry bump as it changes the default for the database: https://gitlab.com/gitlab-org/container-registry/-/releases/v4.40.0-gitlab#4400-2026-05-13 / https://gitlab.com/gitlab-org/container-registry/-/commit/0d6ff19f38420fe1621191ae951687cbd402c892

This update requires us to integrate the DB migrations and also better expose the DB config options.
