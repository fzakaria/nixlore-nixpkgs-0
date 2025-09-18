From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.dashy: init
Date: Thu, 18 Sep 2025 09:35:26 +0000
Message-ID: <443896.c3306486177@nixpkgs.nixlore.dev>
In-Reply-To: <443896@nixpkgs.nixlore.dev>
References: <443896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443896#issuecomment-3306486177
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for the custom settings we could check the content of `<dashy.url>/conf.yml` and compare it to the settings. Here is the dirty draft of the implementation: https://github.com/TheRealGramdalf/nixpkgs/compare/dashy-ui-test...pedorich-n:dashy-ui-test-with-custom.

I also changed from `yq-go` to `formats.yaml` because I was getting some weird 2 vs 4 spaces indentation issues.

Do you think it's worth adding another test in this PR?
