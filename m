From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 19 Aug 2025 13:00:53 +0000
Message-ID: <434438.c3200665443@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-3200665443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> [[ $(qman --version) =~ "1.5.0" ]] && echo "matches"
> ```

Sounds good, I'm going to spend some time and see if I can reproduce this problem, if so I'll open an issue with regard to `versionCheckHook`.
