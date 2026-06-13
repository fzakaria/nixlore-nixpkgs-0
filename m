From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Sat, 13 Jun 2026 02:01:05 +0000
Message-ID: <527062.r4490412691@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#pullrequestreview-4490412691
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution & sorry for taking so long to answer.

Through I cannot confirm that the VSIX contains a Windows binary, I see that it contains a x86-64 binary only compatible to Linux (`result/share/vscode/extensions/ms-python.vscode-python-envs/python-env-tools/bin/pet` after building the derivation).

I confirm that with your changes the extension continues to work on my x86_64-linux system. For aarch64-linux, I can at least confirm that the extension can be packaged & that the binary listed above is built for the correct architecture & platform. For both darwin systems I can only confirm that the source VSIX can be downloaded. (I only own x86_64_linux systems & it seems that I cannot cross-compiling for darwin systems without having a darwin system.)

I am willing to accept the change if you fix my minor remark about the changelog.
