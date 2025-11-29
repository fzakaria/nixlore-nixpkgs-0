From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: 0.8.7 -> 0.9.0
Date: Sat, 29 Nov 2025 07:34:11 +0000
Message-ID: <465805.rc2572861905@nixpkgs.nixlore.dev>
In-Reply-To: <465805.rc2572843946@nixpkgs.nixlore.dev>
References: <465805@nixpkgs.nixlore.dev> <465805.rc2572843946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465805#discussion_r2572861905
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix

```log
❯ Warning: you are using the BTRFS filesystem for /storage, this might introduce issues with Windows Setup!
❯ Requesting Windows 10 from the Microsoft servers...
❯ ERROR: Failed to contact Microsoft servers! Is there an Internet connection or is the server down?
❯ Downloading Windows 10...
❯ ERROR: Failed to download https://software-download.microsoft.com/download/pr/19044.1288.211006-0501.21h2_release_svc_refresh_CLIENT_LTSC_EVAL_x64FRE_en-us.iso , network failure!
❯ Will retry in 5 seconds...
❯ Downloading Windows 10...
❯ ERROR: Failed to download https://software-download.microsoft.com/download/pr/19044.1288.211006-0501.21h2_release_svc_refresh_CLIENT_LTSC_EVAL_x64FRE_en-us.iso , network failure!
❯ Failed to download Windows 10, will try another mirror now...
❯ Downloading Windows 10 from bobpony.com...
❯ ERROR: Failed to download https://dl.bobpony.com/windows/10/en-us_windows_10_enterprise_ltsc_2021_x64_dvd_d289cf96.iso , network failure!
❯ Will retry in 5 seconds...
❯ Downloading Windows 10 from bobpony.com...
❯ ERROR: Failed to download https://dl.bobpony.com/windows/10/en-us_windows_10_enterprise_ltsc_2021_x64_dvd_d289cf96.iso , network failure!
❯ Failed to download Windows 10, will try another mirror now...
❯ Downloading Windows 10 from archive.org...
❯ ERROR: Failed to download https://archive.org/download/en-us_windows_10_enterprise_ltsc_2021_x64_dvd_d289cf96_202302/en-us_windows_10_enterprise_ltsc_2021_x64_dvd_d289cf96.iso , network failure!
❯ Will retry in 5 seconds...
❯ Downloading Windows 10 from archive.org...
❯ ERROR: Failed to download https://archive.org/download/en-us_windows_10_enterprise_ltsc_2021_x64_dvd_d289cf96_202302/en-us_windows_10_enterprise_ltsc_2021_x64_dvd_d289cf96.iso , network failure!
```

more logs, guess the container can't connect to the internet / dns
