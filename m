From: "myaaaaaaaaa" <myaaaaaaaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gemini-cli-bin_0.25.0_=E2=86=92_0.27.3?=
Date: Sun, 08 Feb 2026 04:58:31 +0000
Message-ID: <488105.c3866158829@nixpkgs.nixlore.dev>
In-Reply-To: <488105@nixpkgs.nixlore.dev>
References: <488105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488105#issuecomment-3866158829
X-GitHub-Login: myaaaaaaaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like they improved the auto-update logic to play more nicely with distro packages, so that the workaround is no longer necessary. `gemini-cli` no longer tries to auto-update if it can't find `package.json`:

https://github.com/google-gemini/gemini-cli/blob/563c83c4a320eb2eeb7e1a8b3a8e2fbd0748db4f/packages/cli/src/ui/utils/updateCheck.ts#L50-L68

https://github.com/google-gemini/gemini-cli/blob/563c83c4a320eb2eeb7e1a8b3a8e2fbd0748db4f/packages/cli/src/ui/utils/updateCheck.test.ts#L68-L74
