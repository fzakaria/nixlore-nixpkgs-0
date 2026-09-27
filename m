From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_26.11_=E2=80=93_Release_schedule?=
Date: Sun, 27 Sep 2026 17:30:27 +0000
Message-ID: <567567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567567
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927173027.h8gqnkXspjLsfSo5HfgzqvzwRvXPXqfW8ZpcyWUZkmw@z>

Hi, we are @Scrumplex and @yayayayaka, the [release managers](https://nixos.github.io/release-wiki/Release-Managers.html) for NixOS 26.11 ("Zokor").

We are also happy to work with @NotAShelf and @coolcuber, who will be the [release editors](https://nixos.github.io/release-wiki/Release-Editors.html) for this NixOS release.

Below you can find the release calendar up to the planned release at the end of November 2026. If something feels unclear to you, don't hesitate to reach out, we appreciate questions, feedback and suggestions. We are here to guide the process and make sure this will be a great release for all of us. You can contact us in the [release management matrix room](https://matrix.to/#/#nixos-release-management:nixos.org).

These dates may still change slightly. The decision on how many staging cycles will happen will be made later. When a step is done, it will be announced under this issue or with a separate GitHub issue or [discourse](https://discourse.nixos.org/) post.

<table>
<thead>
  <tr>
    <th>Done?</th>
    <th>Date (UTC)</th>
    <th>Branches Affected</th>
    <th>Events</th>
  </tr>
</thead>
<tbody>
  <tr>
    <td>✅ #567960</td>
    <td>2026-09-28</td>
    <td></td>
    <td>Start discussion about “Feature Freeze &amp; Release Blockers” with
ecosystems maintainers</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>2026-10-12 08:00</td>
    <td>All branches</td>
    <td>Restrict breaking changes to Release Critical Packages</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>2026-10-26 08:00</td>
    <td>All branches</td>
    <td>Restrict all breaking changes with the exception of updates to
    desktop environment</td>
  </tr>
  <tr>
    <td>✅ #580394</td>
    <td rowspan="2"><del>2026-11-02</del> 2026-11-07 <del>08:00</del> 09:30</td>
    <td>`master`</td>
    <td>Wait for `staging-next` merge into `master`,
    <del>begin first `staging-next` cycle</del></td>
  </tr>
  <tr>
    <td>✅ #584347</td>
    <td>`master`</td>
    <td>Begin Zero Hydra Failures campaign</td>
  </tr>
  <tr>
    <td>✅ #588926</td>
    <td rowspan="3"><del>2026-11-09 2026-11-14 08:00</del> 2026-11-16 08:00</td>
    <td>`master`</td>
    <td><del>Wait for first `staging-next` merge into
    `master`</del>; begin <del>second</del> first `staging-next` cycle</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`staging`, `staging-26.11`</td>
    <td>Perform staging branch-off</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`staging`</td>
    <td>Unrestrict all breaking changes; new changes will not be present in
    the release</td>
  </tr>
  <tr>
    <td>✅ #588926</td>
    <td rowspan="2"><del>2026-11-16</del> <del>2026-11-23 08:00</del> 2026-11-23 13:00</td>
    <td>`master`</td>
    <td>Wait for <del>second</del> first `staging-next` merge into
    `master`</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`staging-next`</td>
    <td>Unrestrict all breaking changes; new changes will not be present in
    the release</td>
  </tr>
  <tr>
    <td>✅</td>
    <td rowspan="7"><del>2026-11-16</del> <del>2026-11-23 08:00</del> 2026-11-24 18:00</td>
    <td>`master`, `release-26.11`</td>
    <td>Perform Branch-off, create release channels, create new beta /
    unstable tags</td>
  </tr>
  <tr>
    <td></td>
    <td>`master`</td>
    <td>Mark failing packages as broken</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`master`, `release-26.11`</td>
    <td>Create the release branch and tags</td>
  </tr>
  <tr>
    <td>✅ NixOS/infra#1316 <https://github.com/NixOS/infra/pull/1316></td>
    <td>`release-26.11`</td>
    <td>Create release channels</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`master`, `release-26.11`</td>
    <td>Fixes need to use the “backport” workflow to arrive in the
    release</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`master`</td>
    <td>Unrestrict all breaking changes; new changes will not be present in
    the release</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`release-26.11`</td>
    <td>Prepare for release, finish remaining issues</td>
  </tr>
  <tr>
    <td>✅</td>
    <td><del>2026-11-23</del> <del>2026-11-30 08:00</del> 2026-12-03 08:00</td>
    <td>`release-26.11`</td>
    <td>**Release!** Marks the end of the Zero Hydra Failures
    campaign.</td>
  </tr>
  <tr>
    <td>✅ https://discourse.nixos.org/t/nixos-26-11-release-retrospective/81763</td>
    <td><del>2026-11-30</del> <del>2026-12-06</del> 2026-12-10 18:00</td>
    <td></td>
    <td>Release Retrospective, everyone is invited to give feedback!</td>
  </tr>
  <tr>
    <td></td>
    <td><del>2027-01-04</del> <del>2027-01-11</del> 2027-01-14</td>
    <td></td>
    <td>End of life cleanup</td>
  </tr>
</tbody>
</table>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567567
