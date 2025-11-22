From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.spectacle: segfault upon saving video recording
Date: Sat, 22 Nov 2025 16:18:26 +0000
Message-ID: <464035.c3566851538@nixpkgs.nixlore.dev>
In-Reply-To: <464035@nixpkgs.nixlore.dev>
References: <464035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464035#issuecomment-3566851538
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like the obvious culprit would be the Qt 6.10 upgrade. Unfortunately can't find any relevant issues on the Qt JIRA instance, but this may be due to the ongoing data migration.
