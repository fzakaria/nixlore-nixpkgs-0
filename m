From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 22 Jan 2026 16:53:55 +0000
Message-ID: <480141.r3693510398@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#pullrequestreview-3693510398
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The 7 rebuilds seem reasonable; see my earlier comments w.r.t. the less obvious ones.

The [version-eval-report](https://github.com/NixOS/nixpkgs/actions/runs/21255495264#summary-61170543492) also shows reasonable numbers for recent nix versions:

<table><tr><th>Version</th><th>aarch64-linux</th><th>aarch64-darwin</th><th>x86_64-linux</th><th>x86_64-darwin</th></tr><tr><td>lixPackageSets.git.lix</td><td>145</td><td>83</td><td>157</td><td>88</td></tr><tr><td>lixPackageSets.lix_2_93.lix</td><td>299</td><td>105</td><td>569</td><td>119</td></tr><tr><td>lixPackageSets.lix_2_94.lix</td><td>142</td><td>87</td><td>158</td><td>88</td></tr><tr><td>nixVersions.git</td><td>123</td><td>88</td><td>132</td><td>88</td></tr><tr><td>nixVersions.nix_2_28</td><td>176</td><td>136</td><td>192</td><td>149</td></tr><tr><td>nixVersions.nix_2_30</td><td>134</td><td>83</td><td>149</td><td>80</td></tr><tr><td>nixVersions.nix_2_31</td><td>132</td><td>86</td><td>162</td><td>81</td></tr><tr><td>nixVersions.nix_2_32</td><td>121</td><td>86</td><td>120</td><td>85</td></tr><tr><td>nixVersions.nix_2_33</td><td>121</td><td>85</td><td>125</td><td>89</td></tr></table>

*Evaluation time in seconds without downloading dependencies.*

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
