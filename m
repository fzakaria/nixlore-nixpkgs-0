From: "3333juul" <3333juul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Declared folders aren't added
Date: Thu, 24 Jul 2025 16:33:08 +0000
Message-ID: <427756.c3114117529@nixpkgs.nixlore.dev>
In-Reply-To: <427756@nixpkgs.nixlore.dev>
References: <427756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427756#issuecomment-3114117529
X-GitHub-Login: 3333juul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~/.config/syncthing/config.xml
```
<configuration version="37">
    <device id="AH33REO-A7DKTJ2-WOW2PMV-RBMYWOY-7APMQ7H-F6OHHVW-QNPUAUB-KJTQLAK" name="s21" compression="metadata" introducer="false" skipIntroductionRemovals="false" introducedBy="">
        <address>dynamic</address>
        <paused>false</paused>
        <autoAcceptFolders>false</autoAcceptFolders>
        <maxSendKbps>0</maxSendKbps>
        <maxRecvKbps>0</maxRecvKbps>
        <maxRequestKiB>0</maxRequestKiB>
        <untrusted>false</untrusted>
        <remoteGUIPort>0</remoteGUIPort>
        <numConnections>0</numConnections>
    </device>
    <device id="DQKQIC3-HGHTTVZ-5HTLAYD-XVI36WW-RD7W3NK-PWVZ2AR-LRV5AAV-2DJBQQR" name="desktop" compression="metadata" introducer="false" skipIntroductionRemovals="false" introducedBy="">
        <address>dynamic</address>
        <paused>false</paused>
        <autoAcceptFolders>false</autoAcceptFolders>
        <maxSendKbps>0</maxSendKbps>
        <maxRecvKbps>0</maxRecvKbps>
        <maxRequestKiB>0</maxRequestKiB>
        <untrusted>false</untrusted>
        <remoteGUIPort>0</remoteGUIPort>
        <numConnections>0</numConnections>
    </device>
    <device id="JZ4NQOB-4RIRHM4-AQIHU4O-JGRTEPJ-KXMGI7J-LH5PX3O-S6ZUJEF-7BKGKQ3" name="laptop" compression="metadata" introducer="false" skipIntroductionRemovals="false" introducedBy="">
        <address>dynamic</address>
        <paused>false</paused>
        <autoAcceptFolders>false</autoAcceptFolders>
        <maxSendKbps>0</maxSendKbps>
        <maxRecvKbps>0</maxRecvKbps>
        <maxRequestKiB>0</maxRequestKiB>
        <untrusted>false</untrusted>
        <remoteGUIPort>0</remoteGUIPort>
        <numConnections>0</numConnections>
    </device>
    <device id="VUMQXRR-NBDKLJA-5F2EM56-ZWTQASA-VN5MLHZ-XJUNAFX-ZR5TRDM-LSNOEQV" name="noteAir3" compression="metadata" introducer="false" skipIntroductionRemovals="false" introducedBy="">
        <address>dynamic</address>
        <paused>false</paused>
        <autoAcceptFolders>false</autoAcceptFolders>
        <maxSendKbps>0</maxSendKbps>
        <maxRecvKbps>0</maxRecvKbps>
        <maxRequestKiB>0</maxRequestKiB>
        <untrusted>false</untrusted>
        <remoteGUIPort>0</remoteGUIPort>
        <numConnections>0</numConnections>
    </device>
    <gui enabled="true" tls="false" debugging="false" sendBasicAuthPrompt="false">
        <address>0.0.0.0:8384</address>
        <metricsWithoutAuth>false</metricsWithoutAuth>
        <apikey>7tbNhVjz5ETpuQmRJSNKqvePiLaSEQFu</apikey>
        <theme>default</theme>
    </gui>
    <ldap></ldap>
    <options>
        <listenAddress>default</listenAddress>
        <globalAnnounceServer>default</globalAnnounceServer>
        <globalAnnounceEnabled>true</globalAnnounceEnabled>
        <localAnnounceEnabled>true</localAnnounceEnabled>
        <localAnnouncePort>21027</localAnnouncePort>
        <localAnnounceMCAddr>[ff12::8384]:21027</localAnnounceMCAddr>
        <maxSendKbps>0</maxSendKbps>
        <maxRecvKbps>0</maxRecvKbps>
        <reconnectionIntervalS>60</reconnectionIntervalS>
        <relaysEnabled>true</relaysEnabled>
        <relayReconnectIntervalM>10</relayReconnectIntervalM>
        <startBrowser>true</startBrowser>
        <natEnabled>true</natEnabled>
        <natLeaseMinutes>60</natLeaseMinutes>
        <natRenewalMinutes>30</natRenewalMinutes>
        <natTimeoutSeconds>10</natTimeoutSeconds>
        <urAccepted>-1</urAccepted>
        <urSeen>3</urSeen>
        <urUniqueID></urUniqueID>
        <urURL>https://data.syncthing.net/newdata</urURL>
        <urPostInsecurely>false</urPostInsecurely>
        <urInitialDelayS>1800</urInitialDelayS>
        <autoUpgradeIntervalH>12</autoUpgradeIntervalH>
        <upgradeToPreReleases>false</upgradeToPreReleases>
        <keepTemporariesH>24</keepTemporariesH>
        <cacheIgnoredFiles>false</cacheIgnoredFiles>
        <progressUpdateIntervalS>5</progressUpdateIntervalS>
        <limitBandwidthInLan>false</limitBandwidthInLan>
        <minHomeDiskFree unit="%">1</minHomeDiskFree>
        <releasesURL>https://upgrades.syncthing.net/meta.json</releasesURL>
        <overwriteRemoteDeviceNamesOnConnect>false</overwriteRemoteDeviceNamesOnConnect>
        <tempIndexMinBlocks>10</tempIndexMinBlocks>
        <unackedNotificationID>authenticationUserAndPassword</unackedNotificationID>
        <trafficClass>0</trafficClass>
        <setLowPriority>true</setLowPriority>
        <maxFolderConcurrency>0</maxFolderConcurrency>
        <crashReportingURL>https://crash.syncthing.net/newcrash</crashReportingURL>
        <crashReportingEnabled>true</crashReportingEnabled>
        <stunKeepaliveStartS>180</stunKeepaliveStartS>
        <stunKeepaliveMinS>20</stunKeepaliveMinS>
        <stunServer>default</stunServer>
        <databaseTuning>auto</databaseTuning>
        <maxConcurrentIncomingRequestKiB>0</maxConcurrentIncomingRequestKiB>
        <announceLANAddresses>true</announceLANAddresses>
        <sendFullIndexOnUpgrade>false</sendFullIndexOnUpgrade>
        <auditEnabled>false</auditEnabled>
        <auditFile></auditFile>
        <connectionLimitEnough>0</connectionLimitEnough>
        <connectionLimitMax>0</connectionLimitMax>
        <connectionPriorityTcpLan>10</connectionPriorityTcpLan>
        <connectionPriorityQuicLan>20</connectionPriorityQuicLan>
        <connectionPriorityTcpWan>30</connectionPriorityTcpWan>
        <connectionPriorityQuicWan>40</connectionPriorityQuicWan>
        <connectionPriorityRelay>50</connectionPriorityRelay>
        <connectionPriorityUpgradeThreshold>0</connectionPriorityUpgradeThreshold>
    </options>
    <defaults>
        <folder id="" label="" path="" type="sendreceive" rescanIntervalS="3600" fsWatcherEnabled="true" fsWatcherDelayS="10" fsWatcherTimeoutS="0" ignorePerms="false" autoNormalize="true">
            <filesystemType>basic</filesystemType>
            <device id="JZ4NQOB-4RIRHM4-AQIHU4O-JGRTEPJ-KXMGI7J-LH5PX3O-S6ZUJEF-7BKGKQ3" introducedBy="">
                <encryptionPassword></encryptionPassword>
            </device>
            <minDiskFree unit="%">1</minDiskFree>
            <versioning>
                <cleanupIntervalS>3600</cleanupIntervalS>
                <fsPath></fsPath>
                <fsType>basic</fsType>
            </versioning>
            <copiers>0</copiers>
            <pullerMaxPendingKiB>0</pullerMaxPendingKiB>
            <hashers>0</hashers>
            <order>random</order>
            <ignoreDelete>false</ignoreDelete>
            <scanProgressIntervalS>0</scanProgressIntervalS>
            <pullerPauseS>0</pullerPauseS>
            <maxConflicts>10</maxConflicts>
            <disableSparseFiles>false</disableSparseFiles>
            <disableTempIndexes>false</disableTempIndexes>
            <paused>false</paused>
            <weakHashThresholdPct>25</weakHashThresholdPct>
            <markerName>.stfolder</markerName>
            <copyOwnershipFromParent>false</copyOwnershipFromParent>
            <modTimeWindowS>0</modTimeWindowS>
            <maxConcurrentWrites>2</maxConcurrentWrites>
            <disableFsync>false</disableFsync>
            <blockPullOrder>standard</blockPullOrder>
            <copyRangeMethod>standard</copyRangeMethod>
            <caseSensitiveFS>false</caseSensitiveFS>
            <junctionsAsDirs>false</junctionsAsDirs>
            <syncOwnership>false</syncOwnership>
            <sendOwnership>false</sendOwnership>
            <syncXattrs>false</syncXattrs>
            <sendXattrs>false</sendXattrs>
            <xattrFilter>
                <maxSingleEntrySize>1024</maxSingleEntrySize>
                <maxTotalSize>4096</maxTotalSize>
            </xattrFilter>
        </folder>
        <device id="" compression="metadata" introducer="false" skipIntroductionRemovals="false" introducedBy="">
            <address>dynamic</address>
            <paused>false</paused>
            <autoAcceptFolders>false</autoAcceptFolders>
            <maxSendKbps>0</maxSendKbps>
            <maxRecvKbps>0</maxRecvKbps>
            <maxRequestKiB>0</maxRequestKiB>
            <untrusted>false</untrusted>
            <remoteGUIPort>0</remoteGUIPort>
            <numConnections>0</numConnections>
        </device>
        <ignores></ignores>
    </defaults>
</configuration>
```
syncthing.service
```
Jul 24 18:30:01 laptop systemd[1]: Started Syncthing service.
Jul 24 18:30:01 laptop syncthing[85212]: [start] 2025/07/24 18:30:01 INFO: syncthing v1.30.0 "Gold Grasshopper" (go1.24.4 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade, stnoupgrade]
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: My ID: JZ4NQOB-4RIRHM4-AQIHU4O-JGRTEPJ-KXMGI7J-LH5PX3O-S6ZUJEF-7BKGKQ3
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Hashing performance is 303.50 MB/s
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Overall send rate is unlimited, receive rate is unlimited
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Using discovery mechanism: global discovery server https://discovery-lookup.syncthing.net/v2/?noannounce
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Using discovery mechanism: global discovery server https://discovery-announce-v4.syncthing.net/v2/?nolookup
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Using discovery mechanism: global discovery server https://discovery-announce-v6.syncthing.net/v2/?nolookup
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Relay listener (dynamic+https://relays.syncthing.net/endpoint) starting
Jul 24 18:30:01 laptop syncthing[85212]: 2025/07/24 18:30:01 failed to sufficiently increase receive buffer size (was: 208 kiB, wanted: 7168 kiB, got: 416 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Using discovery mechanism: IPv4 local broadcast discovery on port 21027
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Using discovery mechanism: IPv6 local multicast discovery on address [ff12::8384]:21027
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: QUIC listener ([::]:22000) starting
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: TCP listener ([::]:22000) starting
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: GUI and API listening on [::]:8384
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Access the GUI via the following URL: http://127.0.0.1:8384/
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: My name is "laptop"
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Device AH33REO-A7DKTJ2-WOW2PMV-RBMYWOY-7APMQ7H-F6OHHVW-QNPUAUB-KJTQLAK is "s21" at [dynamic]
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Device DQKQIC3-HGHTTVZ-5HTLAYD-XVI36WW-RD7W3NK-PWVZ2AR-LRV5AAV-2DJBQQR is "desktop" at [dynamic]
Jul 24 18:30:01 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:01 INFO: Device VUMQXRR-NBDKLJA-5F2EM56-ZWTQASA-VN5MLHZ-XJUNAFX-ZR5TRDM-LSNOEQV is "noteAir3" at [dynamic]
Jul 24 18:30:02 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:02 INFO: Established secure connection to AH33REO at 192.168.0.19:50422-81.187.90.2:22067/relay-client/TLS1.3-TLS_AES_128_GCM_SHA256/WAN-P50-62L7JKIR7FMLAFQMPSTV5B44R6
Jul 24 18:30:02 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:02 INFO: Device AH33REO client is "syncthing v1.29.4" named "SM-G991B" at 192.168.0.19:50422-81.187.90.2:22067/relay-client/TLS1.3-TLS_AES_128_GCM_SHA256/WAN-P50-62L7JKI>
Jul 24 18:30:12 laptop syncthing[85212]: [JZ4NQ] 2025/07/24 18:30:12 INFO: Joined relay relay://88.223.107.21:22067
```
syncthing-init.service
```
Jul 24 18:30:00 laptop systemd[1]: syncthing-init.service: Deactivated successfully.
Jul 24 18:30:00 laptop systemd[1]: Stopped Syncthing configuration updater.
Jul 24 18:30:00 laptop systemd[1]: Stopping Syncthing configuration updater...
Jul 24 18:30:01 laptop systemd[1]: Starting Syncthing configuration updater...
Jul 24 18:30:01 laptop kjypy0pac1l8fmcd83c413zqgbnblwwz-merge-syncthing-config[85228]: curl: (7) Failed to connect to 0.0.0.0 port 8384 after 0 ms: Could not connect to server
Jul 24 18:30:02 laptop kjypy0pac1l8fmcd83c413zqgbnblwwz-merge-syncthing-config[85213]: Deleting stale device: JZ4NQOB-4RIRHM4-AQIHU4O-JGRTEPJ-KXMGI7J-LH5PX3O-S6ZUJEF-7BKGKQ3
Jul 24 18:30:02 laptop kjypy0pac1l8fmcd83c413zqgbnblwwz-merge-syncthing-config[85381]: json: cannot unmarshal number into Go struct field noCustomUnmarshal.versioning.params of type string
Jul 24 18:30:02 laptop systemd[1]: Finished Syncthing configuration updater.
```
