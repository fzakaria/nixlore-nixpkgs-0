From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: fix macOS builds
Date: Thu, 29 Oct 2026 13:07:44 +0000
Message-ID: <580491.r5698170084@nixpkgs.nixlore.dev>
In-Reply-To: <580491@nixpkgs.nixlore.dev>
References: <580491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580491#pullrequestreview-5698170084
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for debugging the test failure, the fix roundabout seems to be what I would have expected.

Would you mind adding a short comment to explain the reason for the realpath?
