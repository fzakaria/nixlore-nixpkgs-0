From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] paperless-ngx-beta: init at 3.0.0-beta.rc1
Date: Thu, 07 May 2026 00:55:55 +0000
Message-ID: <517478.c4393288918@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478#issuecomment-4393288918
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` failure is due to a broken dependency (wandb), `aarch64-linux`  due to torchaudio

Neither are touched by this PR, failures are unrelated
