From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prometheus-exporters: Fix storagebox
Date: Fri, 27 Mar 2026 10:18:13 +0000
Message-ID: <503198.c4141588260@nixpkgs.nixlore.dev>
In-Reply-To: <503198@nixpkgs.nixlore.dev>
References: <503198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503198#issuecomment-4141588260
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a good solution.
Error handling is indeed not one of the strengths of this tool 🙈

There is currently also an open issue in the exporter for adding retry behavior (https://github.com/fleaz/prometheus-storagebox-exporter/issues/4)

But I'm not sure when I find the time for that at the moment. But I will leave a note, that I can remove this hack here, when proper retrying is implemented :)
