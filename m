From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Can't do an Element Call
Date: Tue, 14 Jul 2026 09:45:46 +0000
Message-ID: <512307.c4967698742@nixpkgs.nixlore.dev>
In-Reply-To: <512307@nixpkgs.nixlore.dev>
References: <512307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512307#issuecomment-4967698742
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I face the same problem.
Did not find the real root cause, but a quick and dirty fix is to go to dev tools (ctrl+shit+i) and paste `mxSettingsStore.setValue("feature_group_calls", null, "device", true)` in console.
