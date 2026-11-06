From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.icloud3: init at 3.7.7
Date: Fri, 06 Nov 2026 13:24:23 +0000
Message-ID: <582910.c6685872789@nixpkgs.nixlore.dev>
In-Reply-To: <582910@nixpkgs.nixlore.dev>
References: <582910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582910#issuecomment-6685872789
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing for now: the patch only exists to fix an AttributeError in the 3.7.7 options flow, and upstream fixed that in 3.8.0-beta.2 (gcobb321/icloud3@5579a84). 3.7.7 is the newest release, so the PR needs a patch that 3.8.0 makes unnecessary. I'll resubmit once 3.8.0 is out, without any patch.
