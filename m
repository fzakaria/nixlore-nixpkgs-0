From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: disable more timing sensitive tests
Date: Tue, 03 Nov 2026 14:11:45 +0000
Message-ID: <582602.c6606046286@nixpkgs.nixlore.dev>
In-Reply-To: <582602@nixpkgs.nixlore.dev>
References: <582602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582602#issuecomment-6606046286
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests are still failing for me
```
       > failures:
       >     command::client::scripts::tests::missing_editor_reports_the_command_and_preserves_the_io_error::case_1
       >     command::client::scripts::tests::missing_editor_reports_the_command_and_preserves_the_io_error::case_2
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_3_zsh
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_4_fish
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_5_nu
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_6_xonsh
       >     command::client::search::interactive::tests::cd_command_lands_in_directory_in_real_shell::case_7_powershell
       >
       > test result: FAILED. 699 passed; 7 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.38s
```
