From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ssh-generator
Date: Fri, 10 Apr 2026 07:39:24 +0000
Message-ID: <506755.c4221987715@nixpkgs.nixlore.dev>
In-Reply-To: <506755@nixpkgs.nixlore.dev>
References: <506755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506755#issuecomment-4221987715
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following generated service file is broken: https://github.com/systemd/systemd/blob/main/src/ssh-generator/ssh-generator.c#L238
The proposed dropin will not fix the file.
