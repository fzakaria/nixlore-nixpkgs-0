From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: doesn't work with umu-launcher
Date: Sun, 30 Nov 2025 13:03:11 +0000
Message-ID: <465252.c3592533242@nixpkgs.nixlore.dev>
In-Reply-To: <465252@nixpkgs.nixlore.dev>
References: <465252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465252#issuecomment-3592533242
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This discussion is a bit out of hand. To conclude things a bit:

1. 'lutris: completely broken' the title is inflammatory and composed in a way to trigger people. I understand some people's frustration, but they need to understand that this is a community driven project. Some package may not work in the specific configuration you've made and result may be unpredictable. Nobody guarantees that all programs always work in all configurations.
2. After creating a good title that easily reflect the issue, like "lutris: too many levels of symbolic links when using umu", you provide clear reproduction steps so that maintainers or volunteers can reproduce the issue and start working on a fix for it. I kindly asked @zilti to provide that if he wants a resolution to this issue.
3. Some packages, like Lutris, don't provide only a runtime to execute Windows applications using wine (or any derivatives), but act as a unified Game Hub. Lutris can install different emulation applications that are independent of NixOS and integrate those into the application. As a result, the packaging used (FHS) is a bit of a mess, but I don't know how this can be simplified to make it more reliable without changing (or breaking) half of the application's purpose.
