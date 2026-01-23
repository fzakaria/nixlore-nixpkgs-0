From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport release-25.11] ci/pinned:update
Date: Fri, 23 Jan 2026 01:09:28 +0000
Message-ID: <482833.c3787644451@nixpkgs.nixlore.dev>
In-Reply-To: <482833@nixpkgs.nixlore.dev>
References: <482833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482833#issuecomment-3787644451
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Merging promptly to avoid getting out of sync.**

---

One fewer rebuild compared to master:

 Added packages (0)

 Removed packages (0)

 Changed packages (6)
- [extra-container](https://search.nixos.org/packages?channel=unstable&show=extra-container&from=0&size=50&sort=relevance&type=packages&query=extra-container)
- [nix-required-mounts](https://search.nixos.org/packages?channel=unstable&show=nix-required-mounts&from=0&size=50&sort=relevance&type=packages&query=nix-required-mounts)
- [nixos-container](https://search.nixos.org/packages?channel=unstable&show=nixos-container&from=0&size=50&sort=relevance&type=packages&query=nixos-container)
- [nixos-install-tools](https://search.nixos.org/packages?channel=unstable&show=nixos-install-tools&from=0&size=50&sort=relevance&type=packages&query=nixos-install-tools)
- [nixpkgs-manual](https://search.nixos.org/packages?channel=unstable&show=nixpkgs-manual&from=0&size=50&sort=relevance&type=packages&query=nixpkgs-manual)
- [tests.nixos-functions.nixos-test](https://search.nixos.org/packages?channel=unstable&show=tests.nixos-functions.nixos-test&from=0&size=50&sort=relevance&type=packages&query=tests.nixos-functions.nixos-test)

----

[Version comparison report](https://github.com/NixOS/nixpkgs/actions/runs/21267979181?pr=482833#summary-61212652516) looks reasonable:

<table><tr><th>Version</th><th>aarch64-linux</th><th>aarch64-darwin</th><th>x86_64-linux</th><th>x86_64-darwin</th></tr><tr><td>lixPackageSets.git.lix</td><td>135</td><td>77</td><td>125</td><td>81</td></tr><tr><td>lixPackageSets.lix_2_93.lix</td><td>208</td><td>90</td><td>561</td><td>100</td></tr><tr><td>lixPackageSets.lix_2_94.lix</td><td>118</td><td>79</td><td>151</td><td>81</td></tr><tr><td>nixVersions.git</td><td>97</td><td>74</td><td>111</td><td>78</td></tr><tr><td>nixVersions.nix_2_28</td><td>157</td><td>122</td><td>204</td><td>119</td></tr><tr><td>nixVersions.nix_2_30</td><td>116</td><td>69</td><td>112</td><td>76</td></tr><tr><td>nixVersions.nix_2_31</td><td>111</td><td>72</td><td>130</td><td>72</td></tr><tr><td>nixVersions.nix_2_32</td><td>102</td><td>77</td><td>105</td><td>77</td></tr><tr><td>nixVersions.nix_2_33</td><td>101</td><td>81</td><td>111</td><td>80</td></tr></table>

*Evaluation time in seconds without downloading dependencies.*

---

cc @NixOS/nixpkgs-ci who wasn't pinged again, due to the large number of touched files.
