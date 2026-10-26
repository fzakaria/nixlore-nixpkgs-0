From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: disable more tests
Date: Mon, 26 Oct 2026 06:31:05 +0000
Message-ID: <578792.c6409765406@nixpkgs.nixlore.dev>
In-Reply-To: <578792@nixpkgs.nixlore.dev>
References: <578792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578792#issuecomment-6409765406
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting these failures with this patch applied:

```
       > failures:
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_3_zsh
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_4_fish
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_5_nu
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_6_xonsh
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_7_powershell
       >
       > test result: FAILED. 650 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.37s
```

This is an aarch64-linux build running on an x86_64-linux host through QEMU user emulation.

I’m checking whether this also reproduces on nixpkgs master but the build takes a while under emulation.
