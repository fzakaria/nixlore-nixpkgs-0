From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asapo-client: init at 25.03.0
Date: Thu, 25 Sep 2025 07:41:08 +0000
Message-ID: <443444.c3332613882@nixpkgs.nixlore.dev>
In-Reply-To: <443444@nixpkgs.nixlore.dev>
References: <443444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443444#issuecomment-3332613882
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to remove the patch for the CMake version number and replace it with environment variables in `preConfigure` (which hopefully is the right place to put it).
