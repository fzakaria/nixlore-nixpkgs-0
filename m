From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs 20 EOL
Date: Fri, 01 May 2026 18:41:34 +0000
Message-ID: <515284.c4360993072@nixpkgs.nixlore.dev>
In-Reply-To: <515284@nixpkgs.nixlore.dev>
References: <515284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515284#issuecomment-4360993072
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cdktn-cli was stuck on nodejs_20 because on aarch64-linux that's the latest supported version, but if that's being dropped we'll just have to mark it broken there (elsewhere it works with 22). I've raised: https://github.com/NixOS/nixpkgs/pull/515563
