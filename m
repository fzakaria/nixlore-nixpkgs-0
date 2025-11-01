From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.3
Date: Sat, 01 Nov 2025 02:37:25 +0000
Message-ID: <457421.c3475471249@nixpkgs.nixlore.dev>
In-Reply-To: <457421@nixpkgs.nixlore.dev>
References: <457421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457421#issuecomment-3475471249
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This supersedes #440990.

In that PR there were problems reported with the following two tests:

* service::users::tests::test_create_new_user
* service::users::tests::test_create_root_user_if_not_exists

But I did not experience these problems myself. If these tests are a problem, I can disable them as required.

Rather I had problems with two other tests, which I disabled:

* tests::test_setup_logs
* handler::http::router::middlewares::compress::Compress
