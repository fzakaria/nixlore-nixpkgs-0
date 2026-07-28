From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Tue, 28 Jul 2026 20:56:31 +0000
Message-ID: <519119.c5109587582@nixpkgs.nixlore.dev>
In-Reply-To: <519119@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#issuecomment-5109587582
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In, src/backend/common/logging.ts the first parse options call doesn't forward logBaseDir so it resolves against cwd
