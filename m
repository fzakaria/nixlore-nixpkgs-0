From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc303: init at 0.12.3
Date: Fri, 30 Jan 2026 10:24:20 +0000
Message-ID: <461576.c3822979447@nixpkgs.nixlore.dev>
In-Reply-To: <461576@nixpkgs.nixlore.dev>
References: <461576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461576#issuecomment-3822979447
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After I fixed the hash, it still doesn't build:
>
> ```
> jc303> /nix/store/5zysqy676b54p51ba7m56i0rcxzyi3qr-source/src/wrapper/clap-juce-wrapper.cpp:21:10: fatal error: juce_audio_processors/format_types/juce_LegacyAudioParameter.cpp: No such file or directory
> jc303>    21 | #include <juce_audio_processors/format_types/juce_LegacyAudioParameter.cpp>
> jc303>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> jc303> compilation terminated.
> ```
After replacing the patch link, it builds again
